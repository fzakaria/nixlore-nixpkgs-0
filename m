From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: add ConsoleKit backend
Date: Fri, 07 Aug 2026 13:59:29 +0000
Message-ID: <546066.r4883484184@nixpkgs.nixlore.dev>
In-Reply-To: <546066@nixpkgs.nixlore.dev>
References: <546066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546066#pullrequestreview-4883484184
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

what makes this PR especially exciting is that [sessiond](https://github.com/NixOS/nixpkgs/pull/546074) is able to occupy the `ConsoleKit` `dbus` api and present a workable alternative to `(e)logind`

i have been using `sessiond` with these `polkit` patches for a while on my system now and it works exceptionally well! thank you for your work @r0chd 🙇‍♂️

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
