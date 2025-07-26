From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.xapian: missing dist-info files
Date: Sat, 26 Jul 2025 09:58:01 +0000
Message-ID: <428201.c3121579347@nixpkgs.nixlore.dev>
In-Reply-To: <428201@nixpkgs.nixlore.dev>
References: <428201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428201#issuecomment-3121579347
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that now that the notmuch2 bindings aren't causing problems anymore, it is just the xapian-bindings. Oops. This is confusing. Sure I was seeing it complain about notmuch2 before, but maybe I fixed that without noticing.

I believe the xapian-bindings in pypi is just a wrapper to the Python module within the xapian package. Meaning I think that the Python from the package should be able to satisfy the dependencies. From the github page:

> xapian-bindings is a meta-package to simplify installation of the [xapian-bindings](https://xapian.org/download) extension for Python. It determines the version of xapian-bindings to use based on the version of [xapian-core](https://xapian.org/download) installed; downloads and extracts the source code; then runs ./configure, make and make install.

https://github.com/ninemoreminutes/xapian-bindings/
