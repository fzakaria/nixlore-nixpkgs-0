From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Low-hanging fruit to make everyone's lives easier
Date: Thu, 22 Jan 2026 00:39:04 +0000
Message-ID: <478862.c3781881052@nixpkgs.nixlore.dev>
In-Reply-To: <478862@nixpkgs.nixlore.dev>
References: <478862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478862#issuecomment-3781881052
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to tackle the requirement "that do not have any dependent packages"

Could be drop -> check if ci fails, should cause only false negatives not positives
