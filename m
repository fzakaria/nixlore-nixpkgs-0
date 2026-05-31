From: "YanWQ-monad" <YanWQ-monad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-qbittorrent-exporter: 1.13.0 -> 2.0.1
Date: Sun, 31 May 2026 18:32:05 +0000
Message-ID: <526016.c4587659832@nixpkgs.nixlore.dev>
In-Reply-To: <526016@nixpkgs.nixlore.dev>
References: <526016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526016#issuecomment-4587659832
X-GitHub-Login: YanWQ-monad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wonder why [qbit-exp 1.13.0 build](https://hydra.nixos.org/job/nixpkgs/unstable/prometheus-qbittorrent-exporter.aarch64-darwin) is success on aarch64-darwin, as they both contain the same `httptest.NewServer` in testing.
