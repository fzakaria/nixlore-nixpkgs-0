From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: fix build with libcamera 0.8
Date: Thu, 12 Nov 2026 09:45:50 +0000
Message-ID: <586770.c6820231730@nixpkgs.nixlore.dev>
In-Reply-To: <586770@nixpkgs.nixlore.dev>
References: <586770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586770#issuecomment-6820231730
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we have to bodge the version conditionals anyway, maybe just vendor a tiny patch that only has the new code paths?
