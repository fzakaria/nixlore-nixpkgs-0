From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drkonqi: "auto-loading has been declined by your `auto-load safe-path'" and "NoBuildIdException"
Date: Tue, 16 Sep 2025 20:51:52 +0000
Message-ID: <443565.c3300315831@nixpkgs.nixlore.dev>
In-Reply-To: <443565@nixpkgs.nixlore.dev>
References: <443565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443565#issuecomment-3300315831
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are currently infra issues with enabling debug info for every dependency of every package. We try to enable at least most of them, but enabling it everywhere is currently not really practical.
