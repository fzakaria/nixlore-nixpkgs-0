From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker: crashes with SIGABRT during test on kernel 6.16+
Date: Fri, 12 Sep 2025 00:39:56 +0000
Message-ID: <439331.c3283096863@nixpkgs.nixlore.dev>
In-Reply-To: <439331@nixpkgs.nixlore.dev>
References: <439331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439331#issuecomment-3283096863
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can likely be fixed by backporting https://github.com/bus1/dbus-broker/pull/409
