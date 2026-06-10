From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zigbee2mqtt: 2.10.1 -> 2.11.0
Date: Wed, 10 Jun 2026 16:01:31 +0000
Message-ID: <530408.c4672032430@nixpkgs.nixlore.dev>
In-Reply-To: <530408@nixpkgs.nixlore.dev>
References: <530408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530408#issuecomment-4672032430
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt: I plan on backporting the rest of the Z2M updates. My reasoning is that device FW updates sometimes breaks against older Z2M, so we need the latest on the stable branch. Ok?

(I'm currently running Z2M 2.12.0 on NixOS stable to be able to use Aqara FP300, which broke after FW update. And it cannot be downgraded.)
