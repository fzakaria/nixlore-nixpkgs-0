From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin: remove upstream tests in installCheck
Date: Fri, 23 Jan 2026 01:17:28 +0000
Message-ID: <429669.c3787660921@nixpkgs.nixlore.dev>
In-Reply-To: <429669@nixpkgs.nixlore.dev>
References: <429669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429669#issuecomment-3787660921
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW those numerical library tests can sometimes succeed or fail based on your specific machine architecture. Not sure if that's an argument for or against this :P

Is this out of concern for Hydra? Or for a user who might try to install `julia-bin` without cache? I don't see why we'd want to reduce test coverage in the former unless there were a very compelling reason.
