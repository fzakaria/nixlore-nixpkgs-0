From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 2.7.2 -> 4.0.4
Date: Sun, 18 Jan 2026 10:26:38 +0000
Message-ID: <474813.c3765144360@nixpkgs.nixlore.dev>
In-Reply-To: <474813@nixpkgs.nixlore.dev>
References: <474813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474813#issuecomment-3765144360
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bundler 4.0 doesn't work with ruby 3.3 which is not surprising

either we migrate away from ruby version that bundler doesn't support, or we use bundler that is bundled with ruby
