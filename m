From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages: init at 0.9.0
Date: Fri, 29 May 2026 11:33:34 +0000
Message-ID: <524717.r4389140836@nixpkgs.nixlore.dev>
In-Reply-To: <524717@nixpkgs.nixlore.dev>
References: <524717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524717#pullrequestreview-4389140836
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also adds the test binary `stresspatch` to the output. Unsure if this is intentional? 
Would like to get feedback first. I think we can disable that with `subPackages = [ "." ]` probably?
