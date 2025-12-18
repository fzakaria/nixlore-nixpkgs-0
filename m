From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 18:32:07 +0000
Message-ID: <471901.c3671613607@nixpkgs.nixlore.dev>
In-Reply-To: <471901@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#issuecomment-3671613607
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A tests.vmTools.buildHelloInFedora -A tests.vmTools.buildHelloInVM -A tests.vmTools.buildPatchelfInDebian -A tests.vmTools.buildPatchelfInVM -A tests.vmTools.buildPcmanrmInVM -A tests.vmTools.buildStructuredAttrsHelloInVM -A tests.vmTools.testAlma10Image -A tests.vmTools.testAlma9Image -A tests.vmTools.testAmazon2023Image -A tests.vmTools.testCentOSStream10Image -A tests.vmTools.testCentOSStream9Image -A tests.vmTools.testDebian11i386Image -A tests.vmTools.testDebian11x86_64Image -A tests.vmTools.testDebian12i386Image -A tests.vmTools.testDebian12x86_64Image -A tests.vmTools.testDebian13i386Image -A tests.vmTools.testDebian13x86_64Image -A tests.vmTools.testFedora42Image -A tests.vmTools.testFedora43Image -A tests.vmTools.testOracle9Image -A tests.vmTools.testRocky10Image -A tests.vmTools.testRocky9Image -A tests.vmTools.testUbuntu2204i386Image -A tests.vmTools.testUbuntu2204x86_64Image -A tests.vmTools.testUbuntu2404x86_64Image
...
error: cannot download c150d5953b8c162e952dce6b21eb07bd3d4410294d8588fc153f4cb7bd3b1de5-primary.xml.gz from any mirror
error: builder for '/nix/store/2jiz5646iy4xjk8fy8a707zkxzai55gf-c150d5953b8c162e952dce6b21eb07bd3d4410294d8588fc153f4cb7bd3b1de5-primary.xml.gz.drv' failed with exit code 1;
       last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://dl.rockylinux.org/pub/rocky/10/BaseOS/x86_64/os/repodata/c150d5953b8c162e952dce6b21eb07bd3d4410294d8588fc153f4cb7bd3b1de5-primary.xml.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download c150d5953b8c162e952dce6b21eb07bd3d4410294d8588fc153f4cb7bd3b1de5-primary.xml.gz from any mirror
       For full logs, run 'nix log /nix/store/2jiz5646iy4xjk8fy8a707zkxzai55gf-c150d5953b8c162e952dce6b21eb07bd3d4410294d8588fc153f4cb7bd3b1de5-primary.xml.gz.drv'.
error: cannot download 07821a4113533251267432765a2b6e53b1ed3f80d5125f4573bc170c3663367b-primary.xml.gz from any mirror
error: builder for '/nix/store/xabqv1ndv6dsfjvg94n03xm8g9k6f7ff-07821a4113533251267432765a2b6e53b1ed3f80d5125f4573bc170c3663367b-primary.xml.gz.drv' failed with exit code 1;
       last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://dl.rockylinux.org/pub/rocky/10/AppStream/x86_64/os/repodata/07821a4113533251267432765a2b6e53b1ed3f80d5125f4573bc170c3663367b-primary.xml.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download 07821a4113533251267432765a2b6e53b1ed3f80d5125f4573bc170c3663367b-primary.xml.gz from any mirror
       For full logs, run 'nix log /nix/store/xabqv1ndv6dsfjvg94n03xm8g9k6f7ff-07821a4113533251267432765a2b6e53b1ed3f80d5125f4573bc170c3663367b-primary.xml.gz.drv'.
```

the Rocky Linux URLs have disappeared? looking at [the parent URL](https://dl.rockylinux.org/pub/rocky/10/AppStream/x86_64/os/repodata/), it looks like maybe they garbage collect these daily.
