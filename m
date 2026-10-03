From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 13:41:18 +0000
Message-ID: <569726.c5969727088@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-5969727088
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a compromise could be to ship 5.4 with an entry in `meta.knownVulnerabilities`? Alternatively we do have `meta.problems` nowadays though I am not sure if we have standardized on a `unmaintained` problem yet.
