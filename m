From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Tue, 26 Aug 2025 02:57:17 +0000
Message-ID: <436966.rc2299610658@nixpkgs.nixlore.dev>
In-Reply-To: <436966.rc2299489655@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev> <436966.rc2299489655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#discussion_r2299610658
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -208,6 +208,8 @@ with pkgs;
>  
>    aider-chat-full = aider-chat.withOptional { withAll = true; };
>  
> +  amd-debug-tools = callPackage ../by-name/am/amd-debug-tools { };
> +

Removed (though I am surprised by this one. I thought putting the package here would be necessary for the package to be accessible but I removed this line and my nixos config still built so I guess I have some reading to do :shrug: )
