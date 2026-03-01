From: "sauricat" <sauricat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pebl: init at 2.3.0
Date: Sun, 01 Mar 2026 05:35:26 +0000
Message-ID: <495398.c3979178792@nixpkgs.nixlore.dev>
In-Reply-To: <495398@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398#issuecomment-3979178792
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As usual please answer questions outlined in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package.

1. Is the package ready for general use? -- A long-lasting program for 20 years. Some [publication](https://pmc.ncbi.nlm.nih.gov/articles/PMC3897935/) with references. Many sample tests. Previously, it was maintained in [svn](https://svn.code.sf.net/p/pebl/code-0/trunk) and hosted by [sourceforge](https://sourceforge.net/projects/pebl/files/). Now it seems to be reviving and adopting GitHub. The author uses Claude agents to assist them. Don't know if it's a good idea (I don't trust llm's, for now), but maybe a good attempt. At least it's mature enough for academic use, despite the code's quality. I think it's a common flaw for academic software.
2. Does the project have a clear license statement? -- Yes.
3. How realistic is it that it will be used by other people?  -- The original pebl article has been cited [329 times](https://pubmed.ncbi.nlm.nih.gov/?linkname=pubmed_pubmed_citedin&from_uid=24269254). I don't know how many of these researchers might use NixOS. However, the software itself is generic. Moreover, the significance should be emphasized, since it It seems to be the **only** open-source implementation of psychological tests. 
4. Library packages... -- Not applicable.
5. Is the software actively maintained upstream? -- Yes. 
6. Are you willing to maintain the package? -- Yes. It's been many years since I learned about this project.
