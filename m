From: "danielo515" <danielo515@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is promtail under loki package?
Date: Wed, 19 Nov 2025 07:04:26 +0000
Message-ID: <462854.c3551108541@nixpkgs.nixlore.dev>
In-Reply-To: <462854@nixpkgs.nixlore.dev>
References: <462854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462854#issuecomment-3551108541
X-GitHub-Login: danielo515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would it not be? Is there some issue? https://grafana.com/docs/loki/latest/send-data/promtail/

Because they are different things. Loki is a log ingestor, a server,while promtail is just an agent that sends logs to loki.
If I want to install one, I don't want to install the other. Maybe I'm not understaning nix packages, but I thought each file was meant for one package.
