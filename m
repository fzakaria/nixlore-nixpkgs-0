From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/torsocks: do not enable when tor client functionality is used
Date: Tue, 02 Sep 2025 21:19:42 +0000
Message-ID: <426419.c3246820960@nixpkgs.nixlore.dev>
In-Reply-To: <426419@nixpkgs.nixlore.dev>
References: <426419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426419#issuecomment-3246820960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and i'm not sure about approving, i have zero idea how Tor works

tor itself is the daemon and client is when you want to connect a website to it. torsocks is a proxy cli tool for applications. You don't need it when hosting a website and it is also half deprecated in favor of a newer rust one.
