From: "rfaulhaber" <rfaulhaber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Fri, 22 Aug 2025 21:09:24 +0000
Message-ID: <430230.c3215667060@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3215667060
X-GitHub-Login: rfaulhaber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated nixpkgs again today and gave it another try. Bafflingly, Niri will start from a tty now when I just run `niri`, which it wouldn't before, but it won't start from the login manager. I tried GDM, SDDM, and cosmic-greeter. I even tried removing a greeter and display manager and tried staring Niri from the systemd unit manually (`systemctl start --user niri.service`) and that doesn't seem to work.
