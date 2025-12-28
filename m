From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower: fails to hibernate system under (default) strict systemd sandboxing
Date: Sun, 28 Dec 2025 18:27:28 +0000
Message-ID: <447589.c3694941877@nixpkgs.nixlore.dev>
In-Reply-To: <447589@nixpkgs.nixlore.dev>
References: <447589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447589#issuecomment-3694941877
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering why my laptop would keep draining its battery to 0% and then just crash / shut down. Removing sandboxing from `upower` as per above helped.
