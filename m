From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generate-answer-file: init at 2.2
Date: Wed, 11 Feb 2026 14:37:46 +0000
Message-ID: <489390.rc2793656502@nixpkgs.nixlore.dev>
In-Reply-To: <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
References: <489390@nixpkgs.nixlore.dev> <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489390#discussion_r2793656502
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/generate-answer-file/package.nix b/pkgs/by-name/ge/generate-answer-file/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "CLI tool to generate answer files for Ookii.CommandLine";
> +    homepage = "https://github.com/SvenGroot/GenerateAnswerFile";
> +    license = licenses.mit; # or whatever applies
> +    maintainers = with maintainers; [ Cairnstew ];
> +    platforms = platforms.all;
> +  };

This should be at the end of `buildDotnetModule { }`
