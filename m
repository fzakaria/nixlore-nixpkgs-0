From: "shutdaun" <shutdaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tcprelay: init at 0.1.0
Date: Thu, 21 May 2026 14:33:50 +0000
Message-ID: <517418.c4509297085@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418#issuecomment-4509297085
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa

This is a lightweight alternative for TCP (and optionally UDP) traffic forwarding — not a feature-for-feature clone of socat or iptables. The package builds with no extra dependencies (only Go is required for compilation; no runtime dependencies), performs a single relay function, and has a simple syntax. This is not the end of the package's development: I plan to add config file support, adjustable logging levels, and clearer error messages. The package will continue to evolve while keeping its core functionality and minimalism. Unlike socat, which forks a new process per connection, this one uses Go's lightweight goroutines — efficiently handling thousands of concurrent connections without the performance hit
