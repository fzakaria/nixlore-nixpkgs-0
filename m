From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.12.0 -> 0.13.0
Date: Thu, 13 Aug 2026 18:02:13 +0000
Message-ID: <551759.r4930114950@nixpkgs.nixlore.dev>
In-Reply-To: <551759@nixpkgs.nixlore.dev>
References: <551759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551759#pullrequestreview-4930114950
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please do something about the `ModuleNotFoundError: No module named 'numpy'` if it makes sense, like wrapping it with a python interpreter that includes numpy, or adding numpy to PYTHONPATH
