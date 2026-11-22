From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] streamLayeredImage: fix customisation layer determinism
Date: Sun, 22 Nov 2026 14:48:40 +0000
Message-ID: <591746.c7080822806@nixpkgs.nixlore.dev>
In-Reply-To: <591746@nixpkgs.nixlore.dev>
References: <591746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591746#issuecomment-7080822806
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Downside is that this will lose the comment about the customisation layer store path

The one in the `history` field, I see. Could we move that info into the manifest instead? Unlike the customization layer, the manifest already depends on all those paths.
