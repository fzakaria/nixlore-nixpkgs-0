From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: newsboat
Date: Fri, 13 Feb 2026 02:52:25 +0000
Message-ID: <489989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489989
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

On any Darwin system with nix installed, run `nix build nixpkgs#newsboat`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319973887

### Relevant log output
```console
**** Emitted for space concerns ****
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/inoreaderapi.cpp -o src/inoreaderapi.o -c src/inoreaderapi.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/inoreaderurlreader.cpp -o src/inoreaderurlreader.o -c src/inoreaderurlreader.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/itemlistformaction.cpp -o src/itemlistformaction.o -c src/itemlistformaction.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/itemrenderer.cpp -o src/itemrenderer.o -c src/itemrenderer.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/itemutils.cpp -o src/itemutils.o -c src/itemutils.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/itemviewformaction.cpp -o src/itemviewformaction.o -c src/itemviewformaction.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/lineedit.cpp -o src/lineedit.o -c src/lineedit.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/lineview.cpp -o src/lineview.o -c src/lineview.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/links.cpp -o src/links.o -c src/links.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/listformaction.cpp -o src/listformaction.o -c src/listformaction.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/listformatter.cpp -o src/listformatter.o -c src/listformatter.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/listwidgetbackend.cpp -o src/listwidgetbackend.o -c src/listwidgetbackend.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/minifluxapi.cpp -o src/minifluxapi.o -c src/minifluxapi.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/minifluxurlreader.cpp -o src/minifluxurlreader.o -c src/minifluxurlreader.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/newsblurapi.cpp -o src/newsblurapi.o -c src/newsblurapi.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/ocnewsapi.cpp -o src/ocnewsapi.o -c src/ocnewsapi.cpp
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/nix/var/nix/builds/nix-4226-2444818658/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/j8b0nw0nxkh5cbz6014dpd7r6rm9nwhw-newsboat-2.42/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/bd2pljz7hw0iygf9rxgqq28p4i6snl12-sqlite-3.51.2-dev/include -I/nix/store/27hnypizfhndg47s81v9gvc9ywsiqq5p-curl-8.17.0-dev/include -I/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include -I/nix/store/js17xn6gp0d9hdf56hlr4b6r18f5g5w1-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include/ncursesw -I/nix/store/8ghldbq8x4b8r7m3k28s3q324h2zik3k-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/oldreaderapi.cpp -o src/oldreaderapi.o -c src/oldreaderapi.cpp
In file included from src/ocnewsapi.cpp:1:
In file included from include/ocnewsapi.h:5:
In file included from /nix/store/4xn1831cq93sq6iw249110qy3a26rcbx-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/map:593:
In file included from /nix/store/4xn1831cq93sq6iw249110qy3a26rcbx-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__memory/unique_ptr.h:25:
/nix/store/4xn1831cq93sq6iw249110qy3a26rcbx-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__memory/compressed_pair.h:68:57: error: invalid application of 'sizeof' to a function type
   68 |                          is_reference<_ToPad>::value || sizeof(_ToPad) == __datasizeof_v<_ToPad>)>
      |                                                         ^~~~~~~~~~~~~~
/nix/store/4xn1831cq93sq6iw249110qy3a26rcbx-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__memory/unique_ptr.h:162:3: note: in instantiation of default argument for '__compressed_pair_padding<deleter_type>' required here
  162 |   _LIBCPP_COMPRESSED_PAIR(pointer, __ptr_, deleter_type, __deleter_);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/4xn1831cq93sq6iw249110qy3a26rcbx-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__memory/compressed_pair.h:80:38: note: expanded from macro '_LIBCPP_COMPRESSED_PAIR'
   80 |     _LIBCPP_NO_UNIQUE_ADDRESS ::std::__compressed_pair_padding<T2> _LIBCPP_CONCAT3(__padding2_, __LINE__, _)
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/ocnewsapi.cpp:62:11: note: in instantiation of template class 'std::unique_ptr<json_object, int (&)(json_object *)>' requested here
   62 |         JsonUptr feeds_uptr(feeds_query, json_object_put);
      |                  ^
1 error generated.
make: *** [Makefile:193: src/ocnewsapi.o] Error 1
make: *** Waiting for unfinished jobs....
```
### Additional context

This impacts all Darwin systems, and seems to be something related to the apple sdk?

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

@dotlambda @nicknovitski

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489989
