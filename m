From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij-unwrapped: make web server optional
Date: Sun, 16 Aug 2026 05:23:55 +0000
Message-ID: <552794.c5305892360@nixpkgs.nixlore.dev>
In-Reply-To: <552794@nixpkgs.nixlore.dev>
References: <552794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552794#issuecomment-5305892360
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer
I could see that being useful; it would resolve #436559.

- What happens if both `pkgs.zellij` and `pkgs.zellij-no-web` are installed at the same time?
- Should that be a separate PR, or added to this one?
