From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: 3.3.4 -> 3.3.5
Date: Fri, 15 Aug 2025 08:49:35 +0000
Message-ID: <433484.c3190980620@nixpkgs.nixlore.dev>
In-Reply-To: <433484@nixpkgs.nixlore.dev>
References: <433484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433484#issuecomment-3190980620
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff lgtm

I need to adapt the cmake patch. They removed `sdflib` and now directly depend on `trianglemeshdistance`.
