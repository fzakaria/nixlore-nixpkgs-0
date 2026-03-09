From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.oref_alert: 4.1.1 -> 5.2.0
Date: Mon, 09 Mar 2026 15:06:54 +0000
Message-ID: <495208.c4024441132@nixpkgs.nixlore.dev>
In-Reply-To: <495208@nixpkgs.nixlore.dev>
References: <495208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495208#issuecomment-4024441132
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @urbas, thanks for the effort on this, but I think this won't be needed anymore once #496442 is merged, correct?

Great! #496442 upgrades the version of Python used in Home Assistant to 3.14, which will fix the "unknown module" problem, yes.

We can fix the `pytest-cov-stub` problem in a separate PR once #496442 is merged. I'll close this PR.
