From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odhcpd: 0-unstable-2026-11-17 -> 0-unstable-2026-11-30
Date: Wed, 02 Dec 2026 09:12:16 +0000
Message-ID: <596431.c7340534403@nixpkgs.nixlore.dev>
In-Reply-To: <596431@nixpkgs.nixlore.dev>
References: <596431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596431#issuecomment-7340534403
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests need to be updated along with the bump because the latest release removes the `leasefile` and puts `leasedir` in its place and also removes the `leasetrigger` option.
