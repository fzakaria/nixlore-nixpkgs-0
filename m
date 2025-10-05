From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable media staging drivers
Date: Sun, 05 Oct 2025 10:05:38 +0000
Message-ID: <448768.c3368916593@nixpkgs.nixlore.dev>
In-Reply-To: <448768@nixpkgs.nixlore.dev>
References: <448768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448768#issuecomment-3368916593
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor please keep in mind that kernel rebuilds should only merged alongside kernel updates to avoid too much rebuild churn on master (well, until #444973 lands).
