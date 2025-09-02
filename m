From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-ui: 0.55.1 -> 0.56.0
Date: Tue, 02 Sep 2025 16:02:06 +0000
Message-ID: <439579.c3245941246@nixpkgs.nixlore.dev>
In-Reply-To: <439579@nixpkgs.nixlore.dev>
References: <439579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439579#issuecomment-3245941246
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have discovered this error when trying to incorporate in complete NixOS config (with binary wrappers for the services):
> 
> ```
> netbird-client-0.56.0-wrapper-nbc> substitute(): ERROR: file '/nix/store/q5wiphym0p39ihqvy2lq32cg3f69qkks-netbird-client-0.56.0/share/applications/netbird.desktop' does not exist
> ```
> 
> will probably need to investigate in a separate PR

nevermind, this is an artifact of my copy-pasted setup in my own repo
