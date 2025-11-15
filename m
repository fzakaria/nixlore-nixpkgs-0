From: "GEMISIS" <GEMISIS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Sat, 15 Nov 2025 21:16:30 +0000
Message-ID: <461605.c3536902312@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3536902312
X-GitHub-Login: GEMISIS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a heads up for folks seeing this issue: Doesn't look like there's a way to get open-webui working on nixos for the moment due to all of these issues. The overlay stuff I've been trying has ultimately been failing, and I've ended up just spinning up a docker instance.

It would be good if when this gets fixed, there could be some kind of validation for packages getting added to make sure things do not break.
