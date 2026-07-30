From: "isti115" <isti115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Thu, 30 Jul 2026 16:15:29 +0000
Message-ID: <546204.c5133411880@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5133411880
X-GitHub-Login: isti115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ARitz-Cracker @n0099 Thank you very much for the responses! Yes, I get that, but with the first example the content of the paths wasn't the issue, as I didn't even get as far as modifying the environmental variable. If I renamed it to something else (e.g. `XDG_DAATAA_DIRS`), it was visible in the created shell, but with the original name the override had no effect, seemingly as if it was overridden by an even higher level override. In my second example above with the `shellHook` I have used the correct paths and they appeared in `env`, but when I launched Firefox, the text from the browser's UI elements was still missing.

_PS. Is it fine if I ask such follow-up questions in the thread of this closed issue, or should we move this into a discussion / onto the discourse forum?_
