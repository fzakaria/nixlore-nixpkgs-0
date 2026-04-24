From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmix: ensure build info pointing to dev outputs is removed
Date: Fri, 24 Apr 2026 09:41:51 +0000
Message-ID: <512074.c4312165528@nixpkgs.nixlore.dev>
In-Reply-To: <512074@nixpkgs.nixlore.dev>
References: <512074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512074#issuecomment-4312165528
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar which version do you think is better? (1) Removing the references from the final build or (2) wiping the source code clean? Both options work. (1) is the sledgehammer that clears everything but leaves behind a `/nix/store/eeeeee-pacakge-versions` in the build info. (2) is more surgical (?) and leaves an empty string in the build info. 

Note: the build info is only there for human-readable purposes. I am not aware of this being used by a configuration script
