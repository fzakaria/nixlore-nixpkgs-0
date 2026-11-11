From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.19.9 -> 0.22.3
Date: Wed, 11 Nov 2026 13:14:03 +0000
Message-ID: <569348.c6796789415@nixpkgs.nixlore.dev>
In-Reply-To: <569348@nixpkgs.nixlore.dev>
References: <569348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569348#issuecomment-6796789415
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.`

Looks the fix for this is included in #584442. I'll rebase and update to 0.23 when that PR is merged.
