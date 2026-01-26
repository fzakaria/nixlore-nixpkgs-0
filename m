From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: remove unused pcre dependency
Date: Mon, 26 Jan 2026 09:31:23 +0000
Message-ID: <483529.c3798641182@nixpkgs.nixlore.dev>
In-Reply-To: <483529@nixpkgs.nixlore.dev>
References: <483529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483529#issuecomment-3798641182
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. I don't have a good way to test whether this breaks anything but it seems fine to me. AFAIK bespoke does not use pcre for anything internally, and searching for it in the bespoke source turns up [no matches](https://github.com/search?q=repo%3ABespokeSynth%2FBespokeSynth%20%2Fpcre%2F&type=code). In fact, the only usage of regular expressions at all seems to be by cmake in its build system, for manipulating some with python version strings.
