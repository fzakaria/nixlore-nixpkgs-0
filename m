From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Thu, 27 Nov 2025 02:46:00 +0000
Message-ID: <446714.c3583998006@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#issuecomment-3583998006
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> acli is able to start, but I somehow cannot make rovodev work:
> 
> ```
> [test@NixOS:~]$ acli rovodev auth login
> ✓ Authentication successful
> 
> [test@NixOS:~]$ acli rovodev run
> Could not start dynamically linked executable: /home/test/.local/share/acli/1.3.6-stable/plugin/rovodev/atlassian_cli_rovodev
> NixOS cannot run dynamically linked executables intended for generic
> linux environments out of the box. For more information, see:
> https://nix.dev/permalink/stub-ld
> ✗ Error: failed to execute the command
> ```
> 
> If I install rovodev in an ubuntu-distrobox, it works. Here is the link, how to install [rovodev](https://developer.atlassian.com/cloud/acli/guides/install-linux/) and how to get an unscoped [api token](https://id.atlassian.com/manage-profile/security/api-tokens).

I tried to solve it by applying `buildFHSEnv`. Could you please help me test to see if any other plugins can't run? I'm not very familiar with Atlassian plugins here.
