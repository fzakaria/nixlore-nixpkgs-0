From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libperseus-sdr: init at 0.8.2
Date: Tue, 20 Oct 2026 10:03:45 +0000
Message-ID: <576256.c6288447185@nixpkgs.nixlore.dev>
In-Reply-To: <576256@nixpkgs.nixlore.dev>
References: <576256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576256#issuecomment-6288447185
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
         Last 25 log lines:
         >         |                     ^
         > fpga_data.c:141229:21: error: expected '=' or another designator
         >  141229 |     fpga_data_192000,
         >         |                     ^
         > fpga_data.c:141238:21: error: expected '=' or another designator
         >  141238 |     fpga_data_250000,
         >         |                     ^
         > fpga_data.c:141247:21: error: expected '=' or another designator
         >  141247 |     fpga_data_500000,
         >         |                     ^
         > fpga_data.c:141256:22: error: expected '=' or another designator
         >  141256 |     fpga_data_1000000,
         >         |                      ^
         > fpga_data.c:141265:22: error: expected '=' or another designator
         >  141265 |     fpga_data_1600000,
         >         |                      ^
         > fpga_data.c:141274:22: error: expected '=' or another designator
         >  141274 |     fpga_data_2000000,
         >         |                      ^
         > 10 errors generated.

```

I do not want to patch this god damn thing... maybe mark darwin broken is just ok...
