From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitwatch: init at 1.5.0
Date: Tue, 30 Dec 2025 16:39:15 +0000
Message-ID: <436201.rc2653394536@nixpkgs.nixlore.dev>
In-Reply-To: <436201.patch.cb77d5925919@nixpkgs.nixlore.dev>
References: <436201@nixpkgs.nixlore.dev> <436201.patch.cb77d5925919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436201#discussion_r2653394536
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jitwatch/package.nix b/pkgs/by-name/ji/jitwatch/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AdoptOpenJDK";
> +    repo = "jitwatch";
> +    tag = version;
> +    hash = "sha256-ytLjIxfFqy56FsfZUMI7kuOCFr8xKUl8cGpQFM99+0E=";
> +  };
> +
> +  mvnHash = "sha256-J25Ff0xbyKzKPA5MRj4+S43sLKwaSC8SvectmxRoiVI=";

platform specific, got `sha256-BH0jyoMykcxSCgOw7OYoRavnQL3ohfpoQOPQEJAiPUQ=` on aarch64-linux
