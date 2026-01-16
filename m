From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Fri, 16 Jan 2026 10:05:24 +0000
Message-ID: <471062.rc2697829602@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2684695828@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2684695828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2697829602
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/plugin-search-dirs.patch b/pkgs/by-name/yo/yosys/plugin-search-dirs.patch
> @@ -1,45 +0,0 @@
> [...]
> --					if (new_path.find(".so") == std::string::npos)
> --						new_path.append(".so");
> -+				vector<string> all_dirs;
> -+				all_dirs.push_back(install_dir);
> -
> --					return new_path;
> --				}().c_str(), RTLD_LAZY|RTLD_LOCAL);
> -+				char* plugin_dirs = getenv("NIX_YOSYS_PLUGIN_DIRS");

Cool, thanks! :+1: 
Are you also planning to package yosys-slang?
