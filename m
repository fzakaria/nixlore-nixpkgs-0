From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight-gui: fix build with CMake 4.0
Date: Wed, 29 Oct 2025 15:50:10 +0000
Message-ID: <456739.r3394475105@nixpkgs.nixlore.dev>
In-Reply-To: <456739@nixpkgs.nixlore.dev>
References: <456739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456739#pullrequestreview-3394475105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general guidance is to fetch an upstream patch or use postPatch with substituteInPlace --replace-fail to notice when this is no longer required.
