From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.8.4 -> 2.9.2
Date: Fri, 26 Sep 2025 07:14:23 +0000
Message-ID: <436159.r3270502050@nixpkgs.nixlore.dev>
In-Reply-To: <436159@nixpkgs.nixlore.dev>
References: <436159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436159#pullrequestreview-3270502050
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Since I can't comment on all of `disabledTests`:

- Have any of the tests been removed upstream, since they are known to be broken?
- Can any of them be enabled? In particular the segfault one sounds like it could be hiding some broken functionality.
- Are there upstream reports for `pdal_io_hdf_reader_test`  and `pdal_app_plugin_test` ([both possibly fixed](https://github.com/PDAL/PDAL/pull/4647#issuecomment-2769146973)?)? It would probably be good if they were linked here.

Basically, it would be great if it was made as easy as possible to re-enable tests in the future.

Reviewed-by: l0b0 <l0b0@users.noreply.github.com>
