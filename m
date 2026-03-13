From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: direct pre-signed download link
Date: Fri, 13 Mar 2026 12:12:01 +0000
Message-ID: <498820.c4054662833@nixpkgs.nixlore.dev>
In-Reply-To: <498820@nixpkgs.nixlore.dev>
References: <498820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498820#issuecomment-4054662833
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how hard would it be to extend the VM test to make sure it's properly serving pre-signed files? I imagine you'd have to upload a file and obtain a download link?

Should be easy, the link is just a WebDAV prop that can be queried.
