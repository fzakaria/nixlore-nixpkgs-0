From: "elijahr" <elijahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: autopxd2
Date: Sat, 06 Jun 2026 00:15:31 +0000
Message-ID: <524341.c4636555315@nixpkgs.nixlore.dev>
In-Reply-To: <524341@nixpkgs.nixlore.dev>
References: <524341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524341#issuecomment-4636555315
X-GitHub-Login: elijahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Freed-Wu thanks for letting me know. 

The autopxd2 3.2.2 sdist was missing the test helper modules and fixtures. This should now be fixed in autopxd2 3.2.3.
 
Note: there are tests marked `real_headers` that download headers at runtime, if you are running tests in a sandbox that prevents such things, you can skip them with `pytest -m "not real_headers"`.
