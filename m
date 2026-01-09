From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/lint: require to contain a colon with a whitespace
Date: Fri, 09 Jan 2026 10:47:30 +0000
Message-ID: <478326.c3728388630@nixpkgs.nixlore.dev>
In-Reply-To: <478326@nixpkgs.nixlore.dev>
References: <478326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478326#issuecomment-3728388630
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no such standard. Writing it that way is fine, for example, when maintaining staging-next. This script doesn't check for this situation. However, merge commits shouldn't appear in regular pull requests.
