From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Fri, 19 Dec 2025 10:40:12 +0000
Message-ID: <426308.c3674554144@nixpkgs.nixlore.dev>
In-Reply-To: <426308@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#issuecomment-3674554144
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rudesome This looks pretty amazing. I'm currently testing the package.
I assume you're already using this?

One thing I'm currently struggling with is azure generating bash scripts and failing to run them:

    ##[error]Unable to locate executable file: 'bash'. Please verify either the file path exists or the file can be found within a directory specified by the PATH environment variable. Also check the file mode to verify the file is executable.
