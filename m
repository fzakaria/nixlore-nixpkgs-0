From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 15.0.3 -> 15.0.4
Date: Thu, 09 Jul 2026 16:55:30 +0000
Message-ID: <539984.c4927565711@nixpkgs.nixlore.dev>
In-Reply-To: <539984@nixpkgs.nixlore.dev>
References: <539984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539984#issuecomment-4927565711
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems flaky, without any modification they worked the second time. Might be a race, my laptop was under load the first time. This looks suspicious:
> 
> ```
> server # [   68.813914] systemd[1]: Stopping User Runtime Directory /run/user/998...
> server # reloading user units for forgejo...
> server # [   68.872888] systemd[1]: run-user-998.mount: Deactivated successfully.
> server # [   68.879136] systemd[1]: user-runtime-dir@998.service: Deactivated successfully.
> server # [   68.883494] systemd[1]: Stopped User Runtime Directory /run/user/998.
> server # Error: Failed to create /run/user/998/nixos
> server # 
> server # Caused by:
> server #     Permission denied (os error 13)
> server # warning: user activation for forgejo failed
> ```

It's strange that's an issue, I haven't encountered it and it doesn't even have anything to do with our tests.
