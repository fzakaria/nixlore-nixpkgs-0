From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grafana: 13.1.6 -> 13.2.3
Date: Tue, 06 Oct 2026 15:14:50 +0000
Message-ID: <569875.c6019348043@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875#issuecomment-6019348043
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And ui warnings on each graph: "Datasource <id> was not found"

Did you re-add prometheus as your datasource in declarativePlugins?
Because that was the original symptom and how I found out about the behavioral change documented here.
