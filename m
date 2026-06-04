From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: allow fwupd-refresh user to refresh metadata via polkit
Date: Thu, 04 Jun 2026 20:06:54 +0000
Message-ID: <526476.r4431080046@nixpkgs.nixlore.dev>
In-Reply-To: <526476@nixpkgs.nixlore.dev>
References: <526476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526476#pullrequestreview-4431080046
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested & works, fwupd-refresh triggered by the timer:

```
Jun 04 22:02:16 kainas systemd[1]: Starting Refresh fwupd metadata and update motd...
Jun 04 22:02:16 kainas fwupdmgr[81621]: Idle…
Jun 04 22:02:16 kainas fwupdmgr[81621]: Authenticating…
Jun 04 22:02:16 kainas fwupdmgr[81621]: Metadata is up to date; use --force to refresh again.
Jun 04 22:02:16 kainas systemd[1]: fwupd-refresh.service: Deactivated successfully.
Jun 04 22:02:16 kainas systemd[1]: Finished Refresh fwupd metadata and update motd.
```

I should really learn to search the issue tracker before going down these rabbit holes myself :p

thanks for the fix!

Reviewed-by: Jappie3 <Jappie3@users.noreply.github.com>
