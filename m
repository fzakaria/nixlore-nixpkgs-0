From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Fri, 05 Dec 2025 04:57:37 +0000
Message-ID: <467982.r3543113015@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#pullrequestreview-3543113015
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

actually no: split your PR into three commits:
1. new package (without test in passthru)
2. new module
3. new test (and add it to the package's passthru)

See common conventions ([one commit per logical unit](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)), individual title conventions + follow dependency order. The final title format should be `PROGRAM: init at VERSION + nixos module`
