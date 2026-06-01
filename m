From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Mon, 01 Jun 2026 22:59:58 +0000
Message-ID: <525155.c4597168934@nixpkgs.nixlore.dev>
In-Reply-To: <525155@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#issuecomment-4597168934
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, on Darwin, building the existing gradio has one test failure:
> FAILED test/components/test_plot.py::TestPlot::test_static - ModuleNotFoundError: No module named 'matplotlib'
