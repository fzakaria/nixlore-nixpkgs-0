From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: Build from source with `ant`
Date: Thu, 13 Nov 2025 12:57:54 +0000
Message-ID: <452371.c3527694981@nixpkgs.nixlore.dev>
In-Reply-To: <452371@nixpkgs.nixlore.dev>
References: <452371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452371#issuecomment-3527694981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
 ➜ tree result/
 result
├──  bin
│   └──  davmail
└──  share
    └──  davmail
        ├──  davmail
        ├──  davmail.jar
        └──  lib
            ├──  activation-1.1.1.jar
            ├──  commons-codec-1.15.jar
            ├──  commons-collections-3.1.jar
            ├──  commons-logging-1.0.4.jar
            ├──  htmlcleaner-2.29.jar
            ├──  httpclient-4.5.14.jar
            ├──  httpcore-4.4.16.jar
            ├──  jackrabbit-webdav-2.20.15.jar
            ├──  jacocoant-0.8.5.jar
            ├──  javax.mail-1.6.2.jar
            ├──  jcharset-2.0.jar
            ├──  jcifs-1.3.19.jar
            ├──  jdom-1.0.jar
            ├──  jettison-1.5.4.jar
            ├──  reload4j-1.2.26.jar
            ├──  slf4j-api-2.0.16.jar
            ├──  slf4j-reload4j-2.0.16.jar
            ├──  sonarqube-ant-task-2.7.0.1612.jar
            ├──  stax-api-1.0.1.jar
            ├──  stax2-api-3.1.1.jar
            └──  woodstox-core-6.4.0.jar
```

after:

```
 ➜ tree result/
 result
├──  bin
│   └──  davmail
└──  share
    └──  davmail
        ├──  davmail
        ├──  davmail.jar
        └──  lib
            ├──  activation-1.1.1.jar
            ├──  ant-deb-0.0.1.jar
            ├──  commons-codec-1.15.jar
            ├──  commons-collections-3.1.jar
            ├──  commons-logging-1.0.4.jar
            ├──  hamcrest-core-1.3.jar
            ├──  htmlcleaner-2.29.jar
            ├──  httpclient-4.5.14.jar
            ├──  httpcore-4.4.16.jar
            ├──  jackrabbit-webdav-2.20.15.jar
            ├──  jacocoant-0.8.5.jar
            ├──  javax.mail-1.6.2.jar
            ├──  jcharset-2.0.jar
            ├──  jcifs-1.3.19.jar
            ├──  jdom-1.0.jar
            ├──  jettison-1.5.4.jar
            ├──  junit-4.13.1.jar
            ├──  nsisant-1.2.jar
            ├──  reload4j-1.2.26.jar
            ├──  slf4j-api-2.0.16.jar
            ├──  slf4j-reload4j-2.0.16.jar
            ├──  sonarqube-ant-task-2.7.0.1612.jar
            ├──  stax-api-1.0.1.jar
            ├──  stax2-api-3.1.1.jar
            ├──  swt-4.9-gtk-linux-x86_64.jar
            ├──  winrun4j-0.4.5.jar
            └──  woodstox-core-6.4.0.jar
```
