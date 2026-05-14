From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subversionClient: fix Perl bindings with SWIG 4.4
Date: Thu, 14 May 2026 04:01:19 +0000
Message-ID: <517383.rc3238981497@nixpkgs.nixlore.dev>
In-Reply-To: <517383.rc3238293283@nixpkgs.nixlore.dev>
References: <517383@nixpkgs.nixlore.dev> <517383.rc3238293283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517383#discussion_r3238981497
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
> @@ -148,12 +154,7 @@ let
>          fi
>  
>          if test -n "$perlBindings"; then

yes, that makes sense. those lines were added +10 years ago so were using older patterns.
