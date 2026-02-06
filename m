From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Fri, 06 Feb 2026 12:29:38 +0000
Message-ID: <467150.c3860168445@nixpkgs.nixlore.dev>
In-Reply-To: <467150@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#issuecomment-3860168445
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I pulled in all the Python wheels' interpreter version and hash from that PyPI api.
Build on darwin failed because of [python3Packages.pdf2docx](https://github.com/HHR2020/nixpkgs-review-gha/actions/runs/21749881855/job/62744865359#step:6:3990), but that may need to be solved in another pr, and I don't have a mac.
PR should be good now, could you have a look? @SuperSandro2000
