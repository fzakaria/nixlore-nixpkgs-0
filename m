From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-router: use `nodejs` instead of `nodejs_20`
Date: Tue, 13 Jan 2026 22:07:49 +0000
Message-ID: <479833.c3746777604@nixpkgs.nixlore.dev>
In-Reply-To: <479833@nixpkgs.nixlore.dev>
References: <479833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479833#issuecomment-3746777604
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream still pins to nodejs_20 as in https://github.com/musistudio/claude-code-router/blob/v2.0.0/packages/server/Dockerfile#L4.

What's the motivation behind this change?  Is it because Node.js 20 EOL is approaching?
