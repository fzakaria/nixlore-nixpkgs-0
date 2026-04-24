From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davfs2: aclocal: error: couldn't open directory 'm4': No such file or directory
Date: Fri, 24 Apr 2026 00:56:07 +0000
Message-ID: <512953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512953
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

does not build

```
vplanpsql | error: Cannot build '/nix/store/94npxmkgvf5cibibxllq25waq80n4qwb-davfs2-1.7.2.drv'.                                                                                       
vplanpsql |        Reason: builder failed with exit code 1.                                                                                                                           
vplanpsql |        Output paths:                                                                                                                                                      
vplanpsql |          /nix/store/zsywfrb5r9nnn4gg52grifgmi5dz7alw-davfs2-1.7.2                                                                                                         
vplanpsql |        Last 25 log lines:                                                                                                                                                 
vplanpsql |        > Copying file config/intmax.m4                                                                                                                                    
vplanpsql |        > Copying file config/inttypes-pri.m4                                                                                                                              
vplanpsql |        > Copying file config/inttypes_h.m4                                                                                                                                
vplanpsql |        > Copying file config/lcmessage.m4                                                                                                                                 
vplanpsql |        > Copying file config/lock.m4                                                                                                                                      
vplanpsql |        > Copying file config/longlong.m4                                                                                                                                  
vplanpsql |        > Copying file config/printf-posix.m4                                                                                                                              
vplanpsql |        > Copying file config/size_max.m4                                                                                                                                  
vplanpsql |        > Copying file config/stdint_h.m4                                                                                                                                  
vplanpsql |        > Copying file config/threadlib.m4                                                                                                                                 
vplanpsql |        > Copying file config/uintmax_t.m4                                                                                                                                 
vplanpsql |        > Copying file config/visibility.m4                                                                                                                                
vplanpsql |        > Copying file config/wchar_t.m4                                                                                                                                   
vplanpsql |        > Copying file config/wint_t.m4                                                                                                                                    
vplanpsql |        > Copying file config/xsize.m4                                                                                                                                     
vplanpsql |        > Copying file po/Makevars.template                                                                                                                                
vplanpsql |        > autoreconf: running: aclocal --force -I config                                                                                                                   
vplanpsql |        > autoreconf: configure.ac: tracing                                                                                                                                
vplanpsql |        > autoreconf: configure.ac: not using Libtool                                                                                                                      
vplanpsql |        > autoreconf: configure.ac: not using Intltool                                                                                                                     
vplanpsql |        > autoreconf: configure.ac: not using Gtkdoc                                                                                                                       
vplanpsql |        > autoreconf: configure.ac: not running autopoint a second time                                                                                                    
vplanpsql |        > autoreconf: running: aclocal --force -I config -I m4                                                                                                             
vplanpsql |        > aclocal: error: couldn't open directory 'm4': No such file or directory                                                                                          
vplanpsql |        > autoreconf: error: aclocal failed with exit status: 1
```

### Steps to reproduce

try to build

### Expected behaviour

should build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

current nixpkgs master

### Notify maintainers

@fgaz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512953
