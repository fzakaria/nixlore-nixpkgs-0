From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librenms: 26.9.1.1 -> 26.10.2
Date: Fri, 23 Oct 2026 09:31:18 +0000
Message-ID: <577724.c6361859422@nixpkgs.nixlore.dev>
In-Reply-To: <577724@nixpkgs.nixlore.dev>
References: <577724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577724#issuecomment-6361859422
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test is failing:
```
       > librenms # [   37.635220] lnms-api-init-start[1187]: INSERT INTO api_tokens (user_id, token_hash, description) VALUES (1, 'f87f42114e44b63ad1b9e3c3d33d6fbe', 'API User')
       > librenms # [   37.637633] lnms-api-init-start[1187]: --------------
       > librenms # [   37.638688] lnms-api-init-start[1187]: ERROR 1146 (42S02) at line 1: Table 'librenms.api_tokens' doesn't exist
       > librenms # [   37.644984] systemd[1]: lnms-api-init.service: Main process exited, code=exited, status=1/FAILURE
       > librenms # [   37.647978] systemd[1]: lnms-api-init.service: Failed with result 'exit-code'.
       > librenms # [   37.650476] systemd[1]: Failed to start LibreNMS API init.
       > librenms # [   37.653540] systemd[1]: Reached target Multi-User System.
       > librenms # [   37.655206] systemd[1]: Startup finished in 1.008s (kernel) + 3.545s (initrd) + 33.100s (userspace) = 37.654s.
```
