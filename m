From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2026.2 -> 2026.3
Date: Tue, 16 Jun 2026 08:52:55 +0000
Message-ID: <532233.c4716686997@nixpkgs.nixlore.dev>
In-Reply-To: <532233@nixpkgs.nixlore.dev>
References: <532233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532233#issuecomment-4716686997
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird... I can see this:
> 
> ```
> ./result/bin/mullvad-vpn --version
> 2026.3
> Electron version: 39.8.5
> ```
> 
> But nixpkgs-review reports
> 
> ```
> Did not find version 2026.3 in the output of the command /nix/store/zgd0srp338agdr9cb8d4ayqwpfdhxjja-mullvad-vpn-2026.3/bin/mullvad-vpn --version
> [247:0616/084211.508492:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
> ```

maybe because its running in GHA so it cannot execute?

either way i can build and run locally
