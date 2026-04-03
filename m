From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: MinGW cross-compiler with useLLVM = true
Date: Fri, 03 Apr 2026 18:33:38 +0000
Message-ID: <506348.c4184676741@nixpkgs.nixlore.dev>
In-Reply-To: <506348@nixpkgs.nixlore.dev>
References: <506348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506348#issuecomment-4184676741
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if it simplifies things, libatomics can also be told to use raw spinlocks instead of pthread locks
