From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.7.34 -> 1.8.26
Date: Tue, 18 Nov 2025 09:48:45 +0000
Message-ID: <460030.c3546536277@nixpkgs.nixlore.dev>
In-Reply-To: <460030@nixpkgs.nixlore.dev>
References: <460030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460030#issuecomment-3546536277
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue occurs because the `papermill` package is not included in the Python environment. Adding `papermill` via `extraPythonPackages` to the Quarto environment should fix the error. I don't know whether `papermill` should be included by default or if we should keep Quarto minimal and let users extend it as needed.
