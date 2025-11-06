From: "arno4000" <arno4000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deepin desktop: installation fails
Date: Thu, 06 Nov 2025 19:56:43 +0000
Message-ID: <459244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459244
X-GitHub-Login: arno4000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When setting `services.xserver.desktopManager.deepin.enable = true;` in `configuration.nix` or choosing Deepin as desktop environment in the installer, the installation fails with a build error.

### Steps to reproduce

Set  `services.xserver.desktopManager.deepin.enable = true;` in `configuration.nix` or choseDeepin as desktop environment in the installer.

### Expected behaviour

Deepin desktop can be installed

### Screenshots

_No response_

### Relevant log output
```console
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37/bin/bash
[  0%] Built target dxcb_autogen_timestamp_deps
[  2%] Automatic MOC for target dxcb
[  2%] Built target dxcb_autogen
[  5%] Generating dbus_interface.cpp, dbus_interface.h
[  7%] Generating im_interface.cpp, im_interface.h
[ 10%] Automatic RCC for cursors/cursor.qrc
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 12%] Generating moc_im_interface.cpp
[ 15%] Generating moc_dbus_interface.cpp
[ 17%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/dnativesettings.cpp.o
[ 20%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/dbackingstoreproxy.cpp.o
[ 22%] Building CXX object xcb/CMakeFiles/dxcb.dir/dxcb_autogen/mocs_compilation.cpp.o
[ 25%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/dopenglpaintdevice.cpp.o
[ 27%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/dxcbxsettings.cpp.o
[ 30%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/global.cpp.o
[ 32%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/vtablehook.cpp.o
[ 35%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/dplatformsettings.cpp.o
[ 37%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/ddesktopinputselectioncontrol.cpp.o
[ 40%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/dapplicationeventmonitor.cpp.o
[ 42%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/dselectedtexttooltip.cpp.o
[ 45%] Building CXX object xcb/CMakeFiles/dxcb.dir/__/src/dinputselectionhandle.cpp.o
[ 47%] Building C object xcb/CMakeFiles/dxcb.dir/3rdparty/dsimple.c.o
[ 50%] Building C object xcb/CMakeFiles/dxcb.dir/3rdparty/clientwin.c.o
[ 52%] Building CXX object xcb/CMakeFiles/dxcb.dir/dframewindow.cpp.o
[ 55%] Building CXX object xcb/CMakeFiles/dxcb.dir/dforeignplatformwindow_x11.cpp.o
[ 57%] Building CXX object xcb/CMakeFiles/dxcb.dir/dhighdpi.cpp.o
[ 60%] Building CXX object xcb/CMakeFiles/dxcb.dir/dnotitlebarwindowhelper.cpp.o
[ 68%] Linking CXX shared library ../../plugins/iconengines/libdicon.so
[ 70%] Building CXX object platformthemeplugin/CMakeFiles/qdeepin.dir/filedialog_interface.cpp.o
[ 72%] Building CXX object platformthemeplugin/CMakeFiles/qdeepin.dir/filedialogmanager_interface.cpp.o
[ 75%] Building CXX object platformthemeplugin/CMakeFiles/qdeepin.dir/qdeepin_autogen/2SEMU33LXP/qrc_deepin-theme-plugin-icons.cpp.o
[ 77%] Building CXX object platformthemeplugin/CMakeFiles/qdeepin.dir/qdeepin_autogen/EWIEGA46WW/qrc_deepin-theme-plugin.cpp.o
[ 79%] Linking CXX shared library ../../plugins/imageformats/libdsvg.so
[ 81%] Built target dicon
[ 83%] Linking CXX shared library ../../plugins/imageformats/libdci.so
[ 85%] Built target dsvg
[ 87%] Built target dci
[ 62%] Building CXX object xcb/CMakeFiles/dxcb.dir/dplatformbackingstorehelper.cpp.o
[ 65%] Building CXX object xcb/CMakeFiles/dxcb.dir/dplatforminputcontexthook.cpp.o
[ 67%] Building CXX object xcb/CMakeFiles/dxcb.dir/dplatformintegration.cpp.o
In file included from /build/source/src/dplatformsettings.cpp:5:
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::callback_links' [-Wattributes]
   18 | class DPlatformSettings
      |       ^~~~~~~~~~~~~~~~~
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::signal_callback_links' [-Wattributes]
[ 70%] Building CXX object xcb/CMakeFiles/dxcb.dir/dplatformnativeinterfacehook.cpp.o
In file included from /build/source/src/dxcbxsettings.h:9,
                 from /build/source/src/dxcbxsettings.cpp:6:
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::callback_links' [-Wattributes]
   18 | class DPlatformSettings
      |       ^~~~~~~~~~~~~~~~~
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::signal_callback_links' [-Wattributes]
In file included from /build/source/src/dxcbxsettings.h:9,
                 from /build/source/src/dnativesettings.cpp:7:
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::callback_links' [-Wattributes]
   18 | class DPlatformSettings
      |       ^~~~~~~~~~~~~~~~~
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::signal_callback_links' [-Wattributes]
[ 72%] Building CXX object xcb/CMakeFiles/dxcb.dir/dplatformopenglcontexthelper.cpp.o
In file included from /build/source/src/dbackingstoreproxy.cpp:5:
/build/source/src/dbackingstoreproxy.h:44:17: error: 'QPlatformBackingStore::FlushResult deepin_platform_plugin::DBackingStoreProxy::rhiFlush(QWindow*, qreal, const QRegion&, const QPoint&, QPlatformTextureList*, bool)' marked 'override', but does not override
   44 |     FlushResult rhiFlush(QWindow *window, qreal sourceDevicePixelRatio, const QRegion &region,
      |                 ^~~~~~~~
/build/source/src/ddesktopinputselectioncontrol.cpp: In member function 'virtual bool deepin_platform_plugin::DDesktopInputSelectionControl::eventFilter(QObject*, QEvent*)':
/build/source/src/ddesktopinputselectioncontrol.cpp:478:72: warning: 'const QList<QEventPoint>& QTouchEvent::touchPoints() const' is deprecated: Use points() [-Wdeprecated-declarations]
  478 |         QList<QTouchEvent::TouchPoint> tpList = touchEvent->touchPoints();
      |                                                 ~~~~~~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/QMouseEvent:1,
                 from /build/source/src/ddesktopinputselectioncontrol.cpp:16:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:941:31: note: declared here
  941 |     const QList<QEventPoint> &touchPoints() const { return points(); }
      |                               ^~~~~~~~~~~
/build/source/src/ddesktopinputselectioncontrol.cpp:480:38: warning: 'QPointF QEventPoint::lastPos() const' is deprecated: Use lastPosition() [-Wdeprecated-declarations]
  480 |         QPointF touchPos = tp.lastPos();
      |                            ~~~~~~~~~~^~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:20:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qeventpoint.h:103:13: note: declared here
  103 |     QPointF lastPos() const { return lastPosition(); }
      |             ^~~~~~~
/build/source/src/ddesktopinputselectioncontrol.cpp:514:46: warning: 'QPointF QMouseEvent::screenPos() const' is deprecated: Use globalPosition() [-Wdeprecated-declarations]
  514 |         const QPoint mousePos = me->screenPos().toPoint();
      |                                 ~~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:240:13: note: declared here
  240 |     QPointF screenPos() const { return globalPosition(); }
      |             ^~~~~~~~~
/build/source/src/ddesktopinputselectioncontrol.cpp:559:79: warning: 'QPointF QMouseEvent::localPos() const' is deprecated: Use position() [-Wdeprecated-declarations]
  559 |             QMouseEvent *mouseEvent = new QMouseEvent(me->type(), me->localPos(), me->windowPos(), me->screenPos(),
      |                                                                   ~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:236:13: note: declared here
  236 |     QPointF localPos() const { return position(); }
      |             ^~~~~~~~
/build/source/src/ddesktopinputselectioncontrol.cpp:559:96: warning: 'QPointF QMouseEvent::windowPos() const' is deprecated: Use scenePosition() [-Wdeprecated-declarations]
  559 |             QMouseEvent *mouseEvent = new QMouseEvent(me->type(), me->localPos(), me->windowPos(), me->screenPos(),
      |                                                                                   ~~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:238:13: note: declared here
  238 |     QPointF windowPos() const { return scenePosition(); }
      |             ^~~~~~~~~
/build/source/src/ddesktopinputselectioncontrol.cpp:559:113: warning: 'QPointF QMouseEvent::screenPos() const' is deprecated: Use globalPosition() [-Wdeprecated-declarations]
  559 |             QMouseEvent *mouseEvent = new QMouseEvent(me->type(), me->localPos(), me->windowPos(), me->screenPos(),
      |                                                                                                    ~~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:240:13: note: declared here
  240 |     QPointF screenPos() const { return globalPosition(); }
      |             ^~~~~~~~~
/build/source/src/ddesktopinputselectioncontrol.cpp:573:40: warning: 'QPointF QMouseEvent::screenPos() const' is deprecated: Use globalPosition() [-Wdeprecated-declarations]
  573 |         QPoint mousePos = me->screenPos().toPoint();
      |                           ~~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:240:13: note: declared here
  240 |     QPointF screenPos() const { return globalPosition(); }
      |             ^~~~~~~~~
/build/source/src/dselectedtexttooltip.cpp: In constructor 'deepin_platform_plugin::DSelectedTextTooltip::DSelectedTextTooltip()':
/build/source/src/dselectedtexttooltip.cpp:39:37: warning: 'void QGuiApplication::fontChanged(const QFont&)' is deprecated: Handle QEvent::ApplicationFontChange instead [-Wdeprecated-declarations]
   39 |     connect(qApp, &QGuiApplication::fontChanged, this, &DSelectedTextTooltip::onFontChanged);
      |                                     ^~~~~~~~~~~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qscreen_platform.h:19,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qscreen.h:150,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qinputdevice.h:9,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qpointingdevice.h:9,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qeventpoint.h:9,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:20,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/QPaintEvent:1,
                 from /build/source/src/dselectedtexttooltip.cpp:9:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qguiapplication.h:162:87: note: declared here
  162 |     QT_DEPRECATED_VERSION_X_6_0("Handle QEvent::ApplicationFontChange instead")  void fontChanged(const QFont &font);
      |                                                                                       ^~~~~~~~~~~
In file included from /build/source/src/dxcbxsettings.h:9,
                 from /build/source/xcb/dhighdpi.cpp:7:
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::callback_links' [-Wattributes]
   18 | class DPlatformSettings
      |       ^~~~~~~~~~~~~~~~~
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::signal_callback_links' [-Wattributes]
/build/source/src/dxcbxsettings.cpp: In member function 'QByteArray deepin_platform_plugin::DXcbXSettingsPrivate::depopulateSettings()':
/build/source/src/dxcbxsettings.cpp:408:37: warning: 'QVariant::Type QVariant::type() const' is deprecated: Use typeId() or metaType(). [-Wdeprecated-declarations]
  408 |             switch (value.value.type()) {
      |                     ~~~~~~~~~~~~~~~~^~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtCore/QVariant:1,
                 from /build/source/src/dplatformsettings.h:10:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtCore/qvariant.h:432:10: note: declared here
  432 |     Type type() const
      |          ^~~~
/build/source/xcb/dnotitlebarwindowhelper.cpp: In member function 'bool deepin_platform_plugin::DNoTitlebarWindowHelper::windowEvent(QEvent*)':
/build/source/xcb/dnotitlebarwindowhelper.cpp:538:73: warning: 'QPoint QMouseEvent::globalPos() const' is deprecated: Use globalPosition() [-Wdeprecated-declarations]
  538 |         touchBeginPosition = static_cast<QMouseEvent*>(event)->globalPos();
      |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/QMouseEvent:1,
                 from /build/source/xcb/dnotitlebarwindowhelper.cpp:15:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:225:19: note: declared here
  225 |     inline QPoint globalPos() const { return globalPosition().toPoint(); }
      |                   ^~~~~~~~~
/build/source/xcb/dnotitlebarwindowhelper.cpp:542:73: warning: 'QPoint QMouseEvent::globalPos() const' is deprecated: Use globalPosition() [-Wdeprecated-declarations]
  542 |         QPointF currentPos = static_cast<QMouseEvent*>(event)->globalPos();
      |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:225:19: note: declared here
  225 |     inline QPoint globalPos() const { return globalPosition().toPoint(); }
      |                   ^~~~~~~~~
/build/source/xcb/dnotitlebarwindowhelper.cpp:570:74: warning: 'QPoint QMouseEvent::globalPos() const' is deprecated: Use globalPosition() [-Wdeprecated-declarations]
  570 |         g_pressPoint[this] = dynamic_cast<QMouseEvent*>(event)->globalPos();
      |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:225:19: note: declared here
  225 |     inline QPoint globalPos() const { return globalPosition().toPoint(); }
      |                   ^~~~~~~~~
/build/source/xcb/dnotitlebarwindowhelper.cpp:576:47: warning: 'QPointF QMouseEvent::windowPos() const' is deprecated: Use scenePosition() [-Wdeprecated-declarations]
  576 |         if (!windowRect.contains(me->windowPos().toPoint())) {
      |                                  ~~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:238:13: note: declared here
  238 |     QPointF windowPos() const { return scenePosition(); }
      |             ^~~~~~~~~
/build/source/xcb/dnotitlebarwindowhelper.cpp:580:38: warning: 'QPoint QMouseEvent::globalPos() const' is deprecated: Use globalPosition() [-Wdeprecated-declarations]
  580 |         QPointF delta = me->globalPos() - g_pressPoint[this];
      |                         ~~~~~~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:225:19: note: declared here
  225 |     inline QPoint globalPos() const { return globalPosition().toPoint(); }
      |                   ^~~~~~~~~
[ 75%] Building CXX object xcb/CMakeFiles/dxcb.dir/dplatformwindowhelper.cpp.o
[ 77%] Building CXX object xcb/CMakeFiles/dxcb.dir/dxcbwmsupport.cpp.o
[ 80%] Building CXX object xcb/CMakeFiles/dxcb.dir/main.cpp.o
make[2]: *** [xcb/CMakeFiles/dxcb.dir/build.make:144: xcb/CMakeFiles/dxcb.dir/__/src/dbackingstoreproxy.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/xcb/dframewindow.cpp: In member function 'virtual void deepin_platform_plugin::DFrameWindow::mouseMoveEvent(QMouseEvent*)':
/build/source/xcb/dframewindow.cpp:518:17: warning: 'int QMouseEvent::x() const' is deprecated: Use position() [-Wdeprecated-declarations]
  518 |     if (event->x() <= m_contentGeometry.x()) {
      |         ~~~~~~~~^~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/QTouchEvent:1,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface.h:23,
                 from /build/source/xcb/libqt6xcbqpa-dev/6.9.3/qxcbconnection.h:15,
                 from /build/source/xcb/libqt6xcbqpa-dev/6.9.3/qxcbobject.h:6,
                 from /build/source/xcb/libqt6xcbqpa-dev/6.9.3/qxcbwindow.h:16,
                 from /build/source/xcb/dplatformwindowhelper.h:15,
                 from /build/source/xcb/dframewindow.cpp:6:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:227:16: note: declared here
  227 |     inline int x() const { return qRound(position().x()); }
      |                ^
/build/source/xcb/dframewindow.cpp:523:24: warning: 'int QMouseEvent::x() const' is deprecated: Use position() [-Wdeprecated-declarations]
  523 |     } else if (event->x() < m_contentGeometry.right()) {
      |                ~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:227:16: note: declared here
  227 |     inline int x() const { return qRound(position().x()); }
      |                ^
/build/source/xcb/dframewindow.cpp:527:21: warning: 'int QMouseEvent::y() const' is deprecated: Use position() [-Wdeprecated-declarations]
  527 |         if (event->y() <= m_contentGeometry.y()) {
      |             ~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:229:16: note: declared here
  229 |     inline int y() const { return qRound(position().y()); }
      |                ^
/build/source/xcb/dframewindow.cpp:529:45: warning: 'int QMouseEvent::y() const' is deprecated: Use position() [-Wdeprecated-declarations]
  529 |         } else if (!isFixedWidth || event->y() >= m_contentGeometry.bottom()) {
      |                                     ~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:229:16: note: declared here
  229 |     inline int y() const { return qRound(position().y()); }
      |                ^
/build/source/xcb/dframewindow.cpp:534:60: warning: 'int QMouseEvent::x() const' is deprecated: Use position() [-Wdeprecated-declarations]
  534 |     } else if (!isFixedWidth && (!isFixedHeight || event->x() >= m_contentGeometry.right())) {
      |                                                    ~~~~~~~~^~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:227:16: note: declared here
  227 |     inline int x() const { return qRound(position().x()); }
      |                ^
/build/source/xcb/dhighdpi.cpp: In static member function 'static void deepin_platform_plugin::DHighDpi::init()':
/build/source/xcb/dhighdpi.cpp:42:44: warning: 'Qt::AA_DisableHighDpiScaling' is deprecated: High-DPI scaling is always enabled. This attribute no longer has any effect. [-Wdeprecated-declarations]
   42 |     if (QGuiApplication::testAttribute(Qt::AA_DisableHighDpiScaling)
      |                                            ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtCore/qobjectdefs.h:12,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qwindowdefs.h:8,
                 from /build/source/src/global.h:8,
                 from /build/source/xcb/dhighdpi.h:8,
                 from /build/source/xcb/dhighdpi.cpp:5:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtCore/qnamespace.h:462:9: note: declared here
  462 |         AA_DisableHighDpiScaling Q_DECL_ENUMERATOR_DEPRECATED_X(
      |         ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/xcb/dhighdpi.cpp:70:45: warning: 'Qt::AA_EnableHighDpiScaling' is deprecated: High-DPI scaling is always enabled. This attribute no longer has any effect. [-Wdeprecated-declarations]
   70 |     if (!QGuiApplication::testAttribute(Qt::AA_EnableHighDpiScaling)) {
      |                                             ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtCore/qnamespace.h:459:9: note: declared here
  459 |         AA_EnableHighDpiScaling Q_DECL_ENUMERATOR_DEPRECATED_X(
      |         ^~~~~~~~~~~~~~~~~~~~~~~
/build/source/xcb/dhighdpi.cpp:71:43: warning: 'Qt::AA_EnableHighDpiScaling' is deprecated: High-DPI scaling is always enabled. This attribute no longer has any effect. [-Wdeprecated-declarations]
   71 |         QGuiApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
      |                                           ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtCore/qnamespace.h:459:9: note: declared here
  459 |         AA_EnableHighDpiScaling Q_DECL_ENUMERATOR_DEPRECATED_X(
      |         ^~~~~~~~~~~~~~~~~~~~~~~
/build/source/xcb/dhighdpi.cpp: In static member function 'static void deepin_platform_plugin::DHighDpi::onDPIChanged(xcb_connection_t*, const QByteArray&, const QVariant&, void*)':
/build/source/xcb/dhighdpi.cpp:183:144: error: no matching function for call to 'QWindowSystemInterfacePrivate::GeometryChangeEvent::GeometryChangeEvent(QWindow*&, QRect)'
  183 |                 QWindowSystemInterfacePrivate::GeometryChangeEvent gce(window, QHighDpi::fromNativePixels(window->handle()->geometry(), window));
      |                                                                                                                                                ^
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/private/qguiapplication_p.h:32,
                 from /build/source/xcb/dhighdpi.cpp:15:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:104:9: note: candidate: 'QWindowSystemInterfacePrivate::GeometryChangeEvent::GeometryChangeEvent(QWindow*, QRect, QRect)'
  104 |         GeometryChangeEvent(QWindow *window, QRect requestedGeometry, QRect newGeometry);
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:104:9: note:   candidate expects 3 arguments, 2 provided
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:102:11: note: candidate: 'QWindowSystemInterfacePrivate::GeometryChangeEvent::GeometryChangeEvent(const QWindowSystemInterfacePrivate::GeometryChangeEvent&)'
  102 |     class GeometryChangeEvent : public WindowSystemEvent {
      |           ^~~~~~~~~~~~~~~~~~~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:102:11: note:   candidate expects 1 argument, 2 provided
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:102:11: note: candidate: 'QWindowSystemInterfacePrivate::GeometryChangeEvent::GeometryChangeEvent(QWindowSystemInterfacePrivate::GeometryChangeEvent&&)'
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:102:11: note:   candidate expects 1 argument, 2 provided
/build/source/platformthemeplugin/qdeepintheme.cpp: In function 'void updateWindowGeometry(QWindow*)':
/build/source/platformthemeplugin/qdeepintheme.cpp:165:64: error: no matching function for call to 'QWindowSystemInterfacePrivate::GeometryChangeEvent::GeometryChangeEvent(QWindow*&, QRect)'
  165 |                                                                );
      |                                                                ^
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/private/qguiapplication_p.h:32,
                 from /build/source/platformthemeplugin/qdeepintheme.cpp:25:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:104:9: note: candidate: 'QWindowSystemInterfacePrivate::GeometryChangeEvent::GeometryChangeEvent(QWindow*, QRect, QRect)'
  104 |         GeometryChangeEvent(QWindow *window, QRect requestedGeometry, QRect newGeometry);
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:104:9: note:   candidate expects 3 arguments, 2 provided
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:102:11: note: candidate: 'QWindowSystemInterfacePrivate::GeometryChangeEvent::GeometryChangeEvent(const QWindowSystemInterfacePrivate::GeometryChangeEvent&)'
  102 |     class GeometryChangeEvent : public WindowSystemEvent {
      |           ^~~~~~~~~~~~~~~~~~~
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:102:11: note:   candidate expects 1 argument, 2 provided
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:102:11: note: candidate: 'QWindowSystemInterfacePrivate::GeometryChangeEvent::GeometryChangeEvent(QWindowSystemInterfacePrivate::GeometryChangeEvent&&)'
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface_p.h:102:11: note:   candidate expects 1 argument, 2 provided
/build/source/xcb/dplatformopenglcontexthelper.cpp: In function 'void deepin_platform_plugin::drawCornerImage(const QImage&, const QPoint&, QPainter*, const QPainterPath&, QOpenGLFunctions*)':
/build/source/xcb/dplatformopenglcontexthelper.cpp:52:35: warning: 'QImage QImage::mirrored(bool, bool) const &' is deprecated: Use flipped(Qt::Orientations) instead [-Wdeprecated-declarations]
   52 |     tmp_image = tmp_image.mirrored();
      |                 ~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qpixmap.h:13,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qicon.h:10,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qwindow.h:20,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qplatformwindow.h:21,
                 from /build/source/xcb/libqt6xcbqpa-dev/6.9.3/qxcbwindow.h:6,
                 from /build/source/xcb/dplatformwindowhelper.h:15,
                 from /build/source/xcb/dplatformopenglcontexthelper.cpp:7:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qimage.h:220:26: note: declared here
  220 |     [[nodiscard]] QImage mirrored(bool horizontally = false, bool vertically = true) const &
      |                          ^~~~~~~~
make[2]: *** [xcb/CMakeFiles/dxcb.dir/build.make:354: xcb/CMakeFiles/dxcb.dir/dhighdpi.cpp.o] Error 1
In file included from /build/source/xcb/dplatformintegration.cpp:16:
/build/source/src/dbackingstoreproxy.h:44:17: error: 'QPlatformBackingStore::FlushResult deepin_platform_plugin::DBackingStoreProxy::rhiFlush(QWindow*, qreal, const QRegion&, const QPoint&, QPlatformTextureList*, bool)' marked 'override', but does not override
   44 |     FlushResult rhiFlush(QWindow *window, qreal sourceDevicePixelRatio, const QRegion &region,
      |                 ^~~~~~~~
make[2]: *** [platformthemeplugin/CMakeFiles/qdeepin.dir/build.make:227: platformthemeplugin/CMakeFiles/qdeepin.dir/qdeepintheme.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/xcb/dplatformwindowhelper.cpp: In static member function 'static bool deepin_platform_plugin::DPlatformWindowHelper::windowRedirectContent(QWindow*)':
/build/source/xcb/dplatformwindowhelper.cpp:562:19: warning: 'QVariant::Type QVariant::type() const' is deprecated: Use typeId() or metaType(). [-Wdeprecated-declarations]
  562 |     if (value.type() == QVariant::Bool)
      |         ~~~~~~~~~~^~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qopenglcontext.h:28,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qplatformopenglcontext.h:24,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qplatformwindow.h:22,
                 from /build/source/xcb/libqt6xcbqpa-dev/6.9.3/qxcbwindow.h:6,
                 from /build/source/xcb/dplatformwindowhelper.h:15,
                 from /build/source/xcb/dplatformwindowhelper.cpp:5:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtCore/qvariant.h:432:10: note: declared here
  432 |     Type type() const
      |          ^~~~
/build/source/xcb/dplatformwindowhelper.cpp: In member function 'virtual bool deepin_platform_plugin::DPlatformWindowHelper::eventFilter(QObject*, QEvent*)':
/build/source/xcb/dplatformwindowhelper.cpp:615:43: warning: 'QPointF QMouseEvent::localPos() const' is deprecated: Use position() [-Wdeprecated-declarations]
  615 |             const QPointF posF(e->localPos() - m_frameWindow->contentOffsetHint());
      |                                ~~~~~~~~~~~^~
In file included from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/QTouchEvent:1,
                 from /nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/6.9.3/QtGui/qpa/qwindowsysteminterface.h:23,
                 from /build/source/xcb/libqt6xcbqpa-dev/6.9.3/qxcbconnection.h:15,
                 from /build/source/xcb/libqt6xcbqpa-dev/6.9.3/qxcbobject.h:6,
                 from /build/source/xcb/libqt6xcbqpa-dev/6.9.3/qxcbwindow.h:16:
/nix/store/mi969jlnxpiizlmpi0j4n6h8k63iyd3x-qtbase-6.9.3/include/QtGui/qevent.h:236:13: note: declared here
  236 |     QPointF localPos() const { return position(); }
      |             ^~~~~~~~
[ 89%] Linking CXX shared library ../../plugins/iconengines/libdsvgicon.so
make[1]: *** [CMakeFiles/Makefile2:679: platformthemeplugin/CMakeFiles/qdeepin.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 91%] Built target dsvgicon
In file included from /build/source/src/dxcbxsettings.h:9,
                 from /build/source/xcb/dplatformintegration.cpp:40:
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::callback_links' [-Wattributes]
   18 | class DPlatformSettings
      |       ^~~~~~~~~~~~~~~~~
/build/source/src/dplatformsettings.h:18:7: warning: 'deepin_platform_plugin::DPlatformSettings' declared with greater visibility than the type of its field 'deepin_platform_plugin::DPlatformSettings::signal_callback_links' [-Wattributes]
[ 93%] Linking CXX shared library ../../plugins/styles/libchameleon.so
[ 95%] Built target chameleon
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/r7djvl6v7xfkxi0lq9akh2rfvss84xjc-qt6integration-6.0.33.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/nhsbl0nnjksnccskdvhxif7izq7kp98d-dde-launchpad-1.0.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3zsa784ix1rrwr0mp1ncwjnw1x61cshh-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dw3r0iavgkl6c3kb4axq9bpsxwqq8krn-nixos-system-nixos-25.05.812378.ca534a76c4af.drv' failed to build
```
### Additional context

_No response_

### System metadata
```
[root@nixos:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.812378.ca534a76c4af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/8i75in6azd7njlw191gnc5zyg9ds0jh1-nixos-25.05.812378.ca534a76c4af/nixos`
```
### Notify maintainers

@wineee

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459244
