From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: fix cygwin build
Date: Mon, 08 Dec 2025 15:23:34 +0000
Message-ID: <469010.c3627464072@nixpkgs.nixlore.dev>
In-Reply-To: <469010@nixpkgs.nixlore.dev>
References: <469010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469010#issuecomment-3627464072
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is targeting staging because it depends on the bash fix in staging.  I could rebase it on master, but it won't actually build (on cygwin) until staging is merged.
