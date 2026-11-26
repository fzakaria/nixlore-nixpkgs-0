From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Thu, 26 Nov 2026 23:22:52 +0000
Message-ID: <593451.c7205492072@nixpkgs.nixlore.dev>
In-Reply-To: <593451@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451#issuecomment-7205492072
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scrolling up i see a bunch of 
```
itk> /build/source/Modules/Bridge/NumPy/include/itkPyBuffer.hxx:112:36: error: 'PyInt_AsLong' was not declared in this scope; did you mean 'PyLong_AsLong'?
itk>   112 |   numberOfComponents = PyInt_AsLong(numOfComponent);
itk>       |                        ~~~~~~~~~~~~^~~~~~~~~~~~~~~~
itk>       |                        PyLong_AsLong
```
